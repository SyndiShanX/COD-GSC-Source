/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_308d18a9d4a726ba.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_2498b7c75f1dee2d;
#using script_298d21b2d733c498;
#using scripts\mp\ammomods\deadwire.gsc;
#using scripts\mp\ammomods\lightray.gsc;
#using script_353e34c229ca1589;
#using script_38b3a2dd00d469d7;
#using scripts\mp\weaponmetadata.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\common\equipment\molotov.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\ammomods\napalmburst.gsc;
#using script_6c1eb3169ed7bfa8;
#using script_70fa7df687b2e3bf;
#using script_734dce84c468439b;
#using scripts\mp\ammomods\brainrot.gsc;
#using scripts\mp\content_manager.gsc;
#using script_7c4db7d2697593e7;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_util;
#using scripts\mp\spawnlogic;

#namespace clash_ops;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  callback::add(#"player_spawned", &onspawnplayer);
  callback::add(#"player_damaged", &onplayerdamaged);
  callback::add(#"player_connect", &onplayerconnect);
  callback::add(#"player_disconnect", &onplayerdisconnect);
  utility::registersharedfunc(#"ai", #"hash_e1a345cbb430661c", &function_2681d1060bd51f68);
  utility::registersharedfunc(#"combat_hologram", #"hash_b849ff3525b658f1", &function_d0d8958d017bc54c);
  callback::add(#"player_death", &onplayerdeath);
  callback::add(#"hash_dd3cc659d7255154", &function_683dd7ac94a9dea1);
  callback::add(#"hash_bc53f926031ea3f6", &function_aa8543911da326b5);
  callback::add("on_zombie_ai_spawned", &function_376056eb96b08d23);
  callback::add("on_zombie_ai_killed", &function_6ed4bb386145f46);
  utility::registersharedfunc(#"zombie", #"health_scaling_get_starting_health", &namespace_775af9b7afedb6d1::function_28795222258b3cca);
  utility::registersharedfunc(#"zombie", #"health_scaling_get_subclass_health", &namespace_775af9b7afedb6d1::function_2752feb3174ac65c);
  namespace_775af9b7afedb6d1::function_af704fa5835178c9();
  brainrot::function_a29d4f157bc3ad36(&function_4df2486b0448aa09);
  deadwire::function_1ea45e12d8e6ab2c(&function_4bca50e7d85cbbbf);
  napalmburst::function_65aae915df362f02(&function_9cb75b4ad1711865);
  lightray::function_939364b3082f1a07(&function_29ceec023cbe66c4);
  level.teambased = 1;
  level.var_63141d9a04f77f16 = 1;
  level.var_1dff0459b58198e9 = 1;
  level.var_c86b662f976464a8 = 1;
  level.var_cc3b9b1c8c9f3a68 = 1;
  level.var_c998633bab11f3f8 = 1;
  ammo_mod::function_d511871d4bc28a3c();
  content_manager::function_dc0695f879f6ac86();
  weaponmetadata::function_8c1696141e0ce32c();
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.var_4e147a96a4a5740d = game_utility_mp::function_4b7180ed8c2e9742(#"hash_592490e9c56e37da");
  namespace_d2a47c879394e097::function_b6d8b003b2126fc3();
  namespace_9a55388c9191eb1b::init();
  namespace_af3606d8beaf91b8::init();
}

function private function_d0d8958d017bc54c(attractor, ai) {
  return ai.type == "zombie";
}

function function_683dd7ac94a9dea1(params) {
  function_5fa886c41380c071(params.struct);
}

function function_aa8543911da326b5(params) {
  function_5fa886c41380c071(params.struct);
}

function function_c3dc5100d5e2bea6() {
  var_6472c2bfbb7ccd91 = level.var_4e147a96a4a5740d.var_6472c2bfbb7ccd91;
  var_47eb9bd0cfba65f5 = [var_6472c2bfbb7ccd91.var_ec44c23eceaecc19, var_6472c2bfbb7ccd91.var_92027fc1cca34356, var_6472c2bfbb7ccd91.var_dbeb5ddd8a26cdbf];
  var_b8edd9a1c52289a = [[{
      #killstreakref: "ray_gun"}, {
      #killstreakref: "ray_gun_mk2"}], [{
      #killstreakref: "combat_bow"}, {
      #killstreakref: "smart_gun"}, {
      #killstreakref: "death_machine_gun"}, {
      #killstreakref: "hand_cannon"}, {
      #killstreakref: "reaper_drone"}, {
      #killstreakref: "war_machine_launcher"}], [{
      #killstreakref: "zm_minj"}]];
  var_16dc3d567f2dec44 = [];

  for(i = 0; i < 3; i++) {
    var_16dc3d567f2dec44[i] = var_47eb9bd0cfba65f5[i] && var_47eb9bd0cfba65f5[i].size > 0 ? var_47eb9bd0cfba65f5[i] : var_b8edd9a1c52289a[i];
  }

  return var_16dc3d567f2dec44;
}

function function_5fa886c41380c071(classstruct) {
  var_16dc3d567f2dec44 = function_c3dc5100d5e2bea6();
  var_e14455acda34f66d = [classstruct.loadoutkillstreak1, classstruct.loadoutkillstreak2, classstruct.loadoutkillstreak3];

  for(i = 0; i < 3; i++) {
    var_954d04cb47086448 = utility::array_random(var_16dc3d567f2dec44[i]);

    if(var_954d04cb47086448.killstreakref) {
      var_e14455acda34f66d[i] = var_954d04cb47086448.killstreakref;
    }
  }

  classstruct.loadoutkillstreak1 = var_e14455acda34f66d[0];
  classstruct.loadoutkillstreak2 = var_e14455acda34f66d[1];
  classstruct.loadoutkillstreak3 = var_e14455acda34f66d[2];
  function_ad263159be886314(var_e14455acda34f66d);
}

function function_ad263159be886314(var_8dcea9feefe6b66 = []) {
  options = [];

  foreach(slot in function_c3dc5100d5e2bea6()) {
    foreach(option in slot) {
      if(option.killstreakref && !arraycontains(var_8dcea9feefe6b66, option.killstreakref)) {
        options[options.size] = option.killstreakref;
      }
    }
  }

  if(!options.size) {
    return;
  }

  self.var_8c6019c19fcca74c = utility::array_random(options);
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
}

function updategametypedvars() {
  common::updatecommongametypedvars();
}

function onstartgametype() {
  setclientnamemode("auto_change");
  game_utility_mp::setobjectivetext("allies", &"hash_47c285b5ac092893");
  game_utility_mp::setobjectivetext("axis", &"hash_47c285b5ac092893");
  initspawns();
  namespace_65703d98c062a7d0::start();

  level thread function_c32a5fade9085fbd();
  level thread function_a9b58ef6d486b677();
}

function initspawns() {
  if(getdvarint(@ "hash_742caa13b3c2e685")) {
    return;
  }

  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::setactivespawnlogic(#"default");
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_3cdbb94b81729d5f(spawnkey);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_tdm_spawn_allies_start", game["attackers"]);
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_tdm_spawn_axis_start", game["defenders"]);
    spawnlogic::function_17e08e497a9b4136(#"primary", #"primary", "mp_tdm_spawn");
    spawnlogic::function_17e08e497a9b4136(#"fallback", #"fallback", "mp_tdm_spawn_secondary", 1);
  }

  spawnlogic::finalizemap();
}

function onplayerconnect(params) {
  function_ad263159be886314();
  namespace_65703d98c062a7d0::function_33744750fdce2ce(self);
}

function getspawnpoint() {
  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onspawnplayer(spawndata) {
  namespace_65703d98c062a7d0::function_44ac26ccf8918a7(self, spawndata);
  namespace_af3606d8beaf91b8::function_db8e8ff846f8004b(self);
  utility::callsharedfunc(#"zombie", #"hash_d99535fac86238ac", #"energy_mine_spire");
  function_5fa886c41380c071(spawndata.player.classstruct);
}

function onplayerdamaged(damagedata) {
  namespace_65703d98c062a7d0::function_58ed6f42d666abc7(self, damagedata);
}

function onplayerdisconnect(var_c7eaf33350cac458) {
  namespace_65703d98c062a7d0::function_658cc6d2c8ec3d2(self, var_c7eaf33350cac458);
}

function onplayerdeath(data) {
  namespace_65703d98c062a7d0::function_bff624d5c128c599(data);

  if(!isPlayer(data.attacker)) {
    return;
  }

  if(!isDefined(data.attacker.var_794a92e2ff5aad24)) {
    return;
  }

  if(!data.attacker weapon::isprimaryweapon(data.objweapon)) {
    return;
  }

  var_2f67888492e23711 = 0.3;

  if(getdvarint(@ "hash_2ef7efa1f0f94fee", 0) > 0) {
    var_2f67888492e23711 = getdvarint(@ "hash_2ef7efa1f0f94fee", 0);
  }

  if(randomfloat(1) > var_2f67888492e23711) {
    return;
  }

  playersnearby = getplayersinradius(data.victim.origin, 200, undefined, undefined, data.victim, data.victim.team);
  var_8282dc0c543e1066 = getaiarrayinradius(data.victim.origin, 200);

  foreach(player in playersnearby) {
    player function_4a5c3fa33a7dbbea(data);
  }

  foreach(zombie in var_8282dc0c543e1066) {
    zombie function_4a5c3fa33a7dbbea(data);
  }
}

function function_4a5c3fa33a7dbbea(data) {
  ammo_mod::function_8690b51476bd5e87(0, data.inflictor, data.attacker, 0, data.idflags, "MOD_PISTOL_BULLET", data.objweapon, self.origin, data.direction_vec, data.hitloc, data.psoffsettime, undefined, undefined, data.objweapon, 1, data.objweapon, 0, 1, data.attacker.var_794a92e2ff5aad24);
}

function function_4df2486b0448aa09(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_bfdc95276da687fd, var_ddd47269e5d6cd98, var_b2d91ee4aa9cf552, force) {
  if(isPlayer(self)) {
    ai = namespace_3047dff6a502386b::function_84fa91f471681f87(namespace_af3606d8beaf91b8::function_b53a496d6d241505(), self.origin, (0, randomint(360), 0), self.team);
    ai brainrot::function_2fa96fd205e9d8f7(attacker, sweapon);
  }
}

function function_4bca50e7d85cbbbf(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_3459569f97557c2f) {
  if(isPlayer(self)) {
    shock_stick::function_8db896e6f63b004b(attacker, sweapon, undefined, 2.5);
    return;
  }

  deadwire::function_96586ce690694a15(attacker, sweapon, death, mod, vpoint, shitloc, modelindex, var_3459569f97557c2f);
}

function function_9cb75b4ad1711865(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_5b2882f83237222a) {
  if(isPlayer(self)) {
    thread molotov::molotov_burn_for_time(2.5, attacker, attacker, attacker);
    return;
  }

  napalmburst::function_bda956d76cf76213(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_5b2882f83237222a);
}

function function_29ceec023cbe66c4(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_e0efbf29b9f2961d) {
  lightray::function_1ffa747c8a87b592(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, undefined, undefined, 1, undefined, attacker.team);
}

function function_2681d1060bd51f68() {
  return true;
}

function function_376056eb96b08d23(params) {
  zombie = self;
  zombie.spawninfluencer = spawnlogic::addspawninfluencer(#"zombie_ai", zombie.origin, undefined, undefined, zombie);
  zombie namespace_9d8e359c3b1041e5::function_b739495605e4ba8a(1);
}

function function_6ed4bb386145f46(params) {
  zombie = self;
  attacker = params.eattacker;
  spawnlogic::removespawninfluencer(zombie.spawninfluencer);

  if(attacker && !isPlayer(attacker) && isPlayer(attacker.owner)) {
    attacker = attacker.owner;
  }

  if(!isPlayer(attacker)) {
    return;
  }

  if(zombie.var_cf9882e99c9bc0e4.var_7957a5f65931aaea && isDefined(level.var_4e147a96a4a5740d.var_6ae460ce91e4fd32)) {
    attacker thread points::doscoreevent(level.var_4e147a96a4a5740d.var_6ae460ce91e4fd32);
    return;
  }

  if(isDefined(level.gametypebundle.var_991982d965bdf89d)) {
    attacker thread points::doscoreevent(level.gametypebundle.var_991982d965bdf89d);
  }
}

function function_c32a5fade9085fbd() {
  level endon(#"game_ended");

  for(host = gamelogic_mp::gethostplayer(); !host; host = gamelogic_mp::gethostplayer()) {
    wait 1;
  }

  var_70bbdadbbef64711 = host hud_util::createfontstring("<dev string:x24>", 1.5);
  var_70bbdadbbef64711 hud_util::setpoint("<dev string:x2c>", "<dev string:x2c>", -20, 120);
  var_70bbdadbbef64711.color = (1, 1, 0.4);
  var_70bbdadbbef64711.alpha = 1;
  var_1055a6c9a8f6647c = host hud_util::createfontstring("<dev string:x24>", 1.1);
  var_1055a6c9a8f6647c hud_util::setpoint("<dev string:x2c>", "<dev string:x2c>", -20, 142);
  var_1055a6c9a8f6647c.color = (0.8, 0.8, 0.8);
  var_1055a6c9a8f6647c.alpha = 1;
  var_e22ac051d1998a5a = host hud_util::createfontstring("<dev string:x24>", 1.2);
  var_e22ac051d1998a5a hud_util::setpoint("<dev string:x2c>", "<dev string:x2c>", -20, 184);
  var_e22ac051d1998a5a.color = (1, 1, 1);
  var_e22ac051d1998a5a.alpha = 1;

  while(true) {
    titletext = "<dev string:x35>";
    var_60da47521d472d38 = "<dev string:x35>";
    progresstext = "<dev string:x35>";

    if(!getdvarint(@ "hash_dd7332e6abc277f9", 1)) {
      var_70bbdadbbef64711 setdevtext(titletext);
      var_1055a6c9a8f6647c setdevtext(var_60da47521d472d38);
      var_e22ac051d1998a5a setdevtext(progresstext);
      wait 0.5;
      continue;
    }

    task = undefined;

    if(level.var_1304fc1c8fb51e7b) {
      task = level.var_1304fc1c8fb51e7b.active;
    }

    if(task) {
      titletext = task.title ?? "<dev string:x36>";
      var_60da47521d472d38 = task.description ?? "<dev string:x4d>";

      foreach(team in level.teamnamelist) {
        if(progresstext != "<dev string:x35>") {
          progresstext += "<dev string:x6a>";
        }

        progresstext += team + "<dev string:x70>" + (task.teamprogress[team] ?? 0) + "<dev string:x73>" + task.var_d43a28988249f8e5;
      }
    } else {
      titletext = "<dev string:x77>";
    }

    var_70bbdadbbef64711 setdevtext(titletext);
    var_1055a6c9a8f6647c setdevtext(var_60da47521d472d38);
    var_e22ac051d1998a5a setdevtext(progresstext);
    wait 0.25;
  }
}

function function_a9b58ef6d486b677() {
  level endon(#"game_ended");

  for(host = gamelogic_mp::gethostplayer(); !host; host = gamelogic_mp::gethostplayer()) {
    wait 1;
  }

  var_70bbdadbbef64711 = host hud_util::createfontstring("<dev string:x24>", 1.4);
  var_70bbdadbbef64711 hud_util::setpoint("<dev string:x91>", "<dev string:x91>", 10, -100);
  var_70bbdadbbef64711.color = (1, 1, 0.4);
  var_70bbdadbbef64711.alpha = 1;
  var_70bbdadbbef64711 setdevtext("<dev string:x9c>");
  maxlines = 12;
  linespacing = 16;
  var_68054b835c227312 = [];

  for(i = 0; i < maxlines; i++) {
    var_fde1989eed10e2d5 = host hud_util::createfontstring("<dev string:x24>", 1.1);
    var_fde1989eed10e2d5 hud_util::setpoint("<dev string:x91>", "<dev string:x91>", 10, -100 - linespacing * (i + 1));
    var_fde1989eed10e2d5.color = (1, 1, 1);
    var_fde1989eed10e2d5.alpha = 1;
    var_fde1989eed10e2d5 setdevtext("<dev string:x35>");
    var_68054b835c227312[var_68054b835c227312.size] = var_fde1989eed10e2d5;
  }

  while(true) {
    lines = function_c11f78b1a1d56e4e(host);

    for(i = 0; i < maxlines; i++) {
      if(i < lines.size) {
        var_68054b835c227312[i] setdevtext(lines[i]);
        continue;
      }

      var_68054b835c227312[i] setdevtext("<dev string:x35>");
    }

    wait 0.25;
  }
}

function function_c11f78b1a1d56e4e(host) {
  lines = [];

  if(!host.team) {
    return lines;
  }

  var_323eaba7a9c6e678 = level.var_b4f5d478cf93f9a3.var_9add203e4823ba3c[host.team];

  if(var_323eaba7a9c6e678) {
    foreach(perkref in var_323eaba7a9c6e678) {
      if(perkref) {
        lines[lines.size] = "<dev string:xae>" + perkref;
      }
    }
  }

  if(host.var_794a92e2ff5aad24) {
    lines[lines.size] = "<dev string:xb5>" + host.var_794a92e2ff5aad24;
  }

  if(level.var_b4f5d478cf93f9a3.var_46a4974d63c4cbbc[host.team] == 1) {
    lines[lines.size] = "<dev string:xc0>";
  }

  return lines;
}

# /