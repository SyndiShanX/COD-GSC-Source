/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_38e58e8a44ad61f5.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_26bdd21dbb5b5fc8;
#using script_2fe74ee229c972c3;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_dismemberment.gsc;
#using script_5fdf68c7957b0d13;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_50771774fedd8a78;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"hash_48f799b05712df39", &init);
}

function private init() {
  utility::registersharedfunc(#"hash_48f799b05712df39", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"hash_48f799b05712df39", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"hash_48f799b05712df39", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"hash_48f799b05712df39", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_b421636cf6a54df4) {
    var_337abaf6a67108d0.var_63786036e5ba5698 = var_337abaf6a67108d0.var_b421636cf6a54df4 * 1000;
  }

  if(var_337abaf6a67108d0.var_3e1169c1af9c3a8) {
    var_2b1f270043cc62d2 = "explosive_delivery_explosion_vfx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[var_2b1f270043cc62d2] = loadfxasset(var_337abaf6a67108d0.var_3e1169c1af9c3a8);
    var_337abaf6a67108d0.var_b56613742aa6e595 = var_2b1f270043cc62d2;
  }

  if(var_337abaf6a67108d0.var_5dce598ac65cd951) {
    var_36bc132c13c58d3b = "explosive_delivery_warning_vfx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[var_36bc132c13c58d3b] = loadfxasset(var_337abaf6a67108d0.var_5dce598ac65cd951);
    var_337abaf6a67108d0.var_4e7de67ec753e924 = var_36bc132c13c58d3b;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_6472fb77be8991af, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_cc72e7149420a9db, "<dev string:x5f>");
  assert(var_337abaf6a67108d0.var_63786036e5ba5698, "<dev string:xa4>");
  assert(var_337abaf6a67108d0.var_e07894aa927a454a, "<dev string:xd9>");
  assert(var_337abaf6a67108d0.var_55566c226e6d7085, "<dev string:x117>");
  assert(var_337abaf6a67108d0.var_6a722898126c93d6, "<dev string:x155>");
  assert(var_337abaf6a67108d0.var_2758d34d171d56a7, "<dev string:x192>");
  assert(var_337abaf6a67108d0.var_f764646633256f73, "<dev string:x1d3>");
  assert(var_337abaf6a67108d0.var_d6003b873584d698, "<dev string:x20e>");
  self.var_51e356a79e28a7e = {
    #var_680df4badee6da0d: undefined, #var_87449c973343263: undefined, #var_3cc547d7025a5c04: 0, #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_f0d4635d48fb8e9f) {
    zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
  }

  if(var_337abaf6a67108d0.var_9ceb815d07d283bf) {
    agent_utils::function_bc89b9076dd93902(&function_17fdfda41f9aa95a);
  }

  return true;
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  result = [var_337abaf6a67108d0.var_d6003b873584d698];

  if(var_337abaf6a67108d0.var_25e40e7bc2651998) {
    result[result.size] = var_337abaf6a67108d0.var_25e40e7bc2651998;
  }

  return result;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_f0d4635d48fb8e9f) {
    zombie_utils::function_10c0c35c21e3ed9d(&function_17fdfda41f9aa95a);
  }

  if(var_337abaf6a67108d0.var_9ceb815d07d283bf) {
    agent_utils::function_def5273cfe3c9109(&function_17fdfda41f9aa95a);
  }

  self.var_51e356a79e28a7e = undefined;
}

function private function_17fdfda41f9aa95a(dmg_struct) {
  attacker = dmg_struct.eattacker;
  var_da55798eb12048a0 = attacker.var_51e356a79e28a7e;
  bundle = var_da55798eb12048a0.bundle;

  if(!function_4f491080d71fa328(var_da55798eb12048a0, bundle, dmg_struct)) {
    return dmg_struct.idamage;
  }

  thread function_58a9a49a963af2b(attacker, var_da55798eb12048a0, bundle);
  return 0;
}

function private function_4f491080d71fa328(var_da55798eb12048a0, bundle, dmg_struct) {
  if(!utility::isbulletdamage(dmg_struct.smeansofdeath)) {
    return false;
  }

  if(zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  if(namespace_61dff66555a7651d::is_crawling()) {
    return false;
  }

  var_d7437a31e5bc7bb3 = namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(var_d7437a31e5bc7bb3 && var_d7437a31e5bc7bb3 > bundle.var_f764646633256f73) {
    return false;
  }

  inflictor = dmg_struct.einflictor;

  if(inflictor && inflictor zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  if(var_da55798eb12048a0.var_3cc547d7025a5c04 >= bundle.var_cc72e7149420a9db) {
    return false;
  }

  if(var_da55798eb12048a0.var_87449c973343263 && gettime() - var_da55798eb12048a0.var_87449c973343263 < bundle.var_63786036e5ba5698) {
    return false;
  }

  var_dd4e6b80d55fa6b3 = self.health - dmg_struct.idamage;
  var_1b427daee5caa57c = self.maxhealth * bundle.var_6a722898126c93d6;

  if(var_dd4e6b80d55fa6b3 > var_1b427daee5caa57c) {
    return false;
  }

  if(!utility::percent_chance(bundle.var_6472fb77be8991af)) {
    return false;
  }

  return true;
}

function private function_58a9a49a963af2b(attacker, var_da55798eb12048a0, bundle) {
  var_da55798eb12048a0.var_3cc547d7025a5c04++;
  var_da55798eb12048a0.var_87449c973343263 = gettime();
  var_da55798eb12048a0.var_680df4badee6da0d = [];

  if(getdvarint(@ "hash_c9cc72fc1238c92c", 0)) {
    iprintlnbold("<dev string:x24c>" + var_da55798eb12048a0.var_3cc547d7025a5c04);
  }

  function_8a59e882252d14aa(attacker, bundle);
  function_8b63810f6a08c589(bundle.var_8fdaace73f216e2c);
  function_c545851705e795b1(var_da55798eb12048a0, bundle);
  thread function_eea3d47c52b65b4a(attacker, bundle);
  assert(!callback::exists("<dev string:x261>", &function_7054cbfc2446423c, undefined, 1));
  callback::add("killed_body_cloned", &function_7054cbfc2446423c, {
    #var_40f8bfdccfee51bf: var_da55798eb12048a0, #attacker: attacker
  });
  callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7, {
    #var_40f8bfdccfee51bf: var_da55798eb12048a0, #attacker: attacker
  });
  self.var_9cf9051d40e9cd4e = 1;
}

function private function_c545851705e795b1(var_da55798eb12048a0, bundle) {
  if(!bundle.var_60e970da8e970675) {
    return;
  }

  radius = bundle.var_691fc1ad37b9d73c;
  var_9663ff08cb762ef9 = radius * radius;
  assert(radius > 0);
  function_dc4d9239184cdebc(bundle);
  ai_array = getaiarrayinradius(self.origin, radius, "team_hundred_ninety");

  if(getdvarint(@ "hash_c9cc72fc1238c92c", 0)) {
    sphere(self.origin, radius, (0.9, 0.7, 0.6), 0, int(bundle.var_2758d34d171d56a7 / level.framedurationseconds));
  }

  foreach(agent in ai_array) {
    if(agent == self || agent.unittype != "soldier") {
      continue;
    }

    data = {
      #var_35d882b84c2a7f8c: agent.var_32120addd78eb2d8, #var_b52ed6aa5e11097a: agent.meleebashmaxdistsq, #var_7e893852ac5265a2: agent.meleechargedist, #var_42e977601f19b98: agent.meleechargedistvsplayer, #var_826cc5af93de225e: agent canusecover(), #var_a12148bd90cccd22: agent.meleetryhard, #var_d91cf92bafb76824: agent.dontevershoot, #var_cdb60b67a983db68: agent.meleeonly, #entity: agent
    };
    var_da55798eb12048a0.var_680df4badee6da0d[var_da55798eb12048a0.var_680df4badee6da0d.size] = data;
    agent.meleeonly = 1;
    agent.dontevershoot = 1;
    agent.meleetryhard = 1;
    agent setcanusecover(0);
    agent setgoalentity(self, 32);
    agent.meleechargedistvsplayer = radius;
    agent.meleechargedist = radius;
    agent.meleebashmaxdistsq = var_9663ff08cb762ef9;
    agent.var_32120addd78eb2d8 = radius;
  }
}

function private function_dc4d9239184cdebc(bundle) {
  if(!bundle.var_39acfebef9db5a50) {
    return;
  }

  if(self.unittype != "soldier") {
    return;
  }

  radius = bundle.var_691fc1ad37b9d73c;
  self setcanusecover(0);
  self function_fa32376aaa88a7a2(self.origin, radius);
  var_dd3333d39c533284 = bundle.var_a18ce83713223bea;

  if(var_dd3333d39c533284) {
    self.meleealwayswin = 1;
    self.meleeonly = 1;
    self.dontevershoot = 1;
    self.meleetryhard = 1;
    self.meleechargedistvsplayer = radius;
    self.meleechargedist = radius;
    self.meleebashmaxdistsq = radius * radius;
    self.var_32120addd78eb2d8 = radius;
  }
}

function private function_dbbd5a596f1fa488(var_da55798eb12048a0) {
  foreach(var_9c028348c9b086b8 in var_da55798eb12048a0.var_680df4badee6da0d) {
    entity = var_9c028348c9b086b8.entity;

    if(isalive(entity)) {
      entity.meleeonly = var_9c028348c9b086b8.var_cdb60b67a983db68;
      entity.dontevershoot = var_9c028348c9b086b8.var_d91cf92bafb76824;
      entity.meleetryhard = var_9c028348c9b086b8.var_a12148bd90cccd22;
      entity.meleechargedistvsplayer = var_9c028348c9b086b8.var_42e977601f19b98;
      entity.meleechargedist = var_9c028348c9b086b8.var_7e893852ac5265a2;
      entity.meleebashmaxdistsq = var_9c028348c9b086b8.var_b52ed6aa5e11097a;
      entity.var_32120addd78eb2d8 = var_9c028348c9b086b8.var_35d882b84c2a7f8c;
      entity cleargoalentity();
      entity setcanusecover(var_9c028348c9b086b8.var_826cc5af93de225e);
    }
  }

  var_da55798eb12048a0.var_680df4badee6da0d = [];
}

function private function_8a59e882252d14aa(attacker, bundle) {
  utility::callsharedfunc(#"zombie_utils", #"turn_ai", attacker, {
    #state: #"brainrot_on", #part: #"brainrot"});
  namespace_1737a6b20b5b89c4::cancel_stun();
  self disableaimassist();
  self.var_914a5379b8e8fd3 = 1;
  self.owner = attacker;
  self.skillref = #"hash_48f799b05712df39";
  function_a3d5efc202278254(bundle);
  thread function_cb1d2ca2e9892437(bundle);
}

function private function_8b63810f6a08c589(var_8f87339f9e937af1) {
  if(!var_8f87339f9e937af1) {
    return;
  }

  if(!threatbiasgroupexists("explosive_delivery_target")) {
    createthreatbiasgroup("explosive_delivery_target");
  }

  setthreatbias("explosive_delivery_target", "team_two_hundred", var_8f87339f9e937af1);
  setthreatbias("explosive_delivery_target", "team_hundred_ninety", var_8f87339f9e937af1);
  self setthreatbiasgroup("explosive_delivery_target");
}

function private function_eea3d47c52b65b4a(attacker, bundle) {
  self endon(#"death");
  wait bundle.var_2758d34d171d56a7;

  if(isalive(self)) {
    self kill();
  }
}

function private function_a3d5efc202278254(bundle) {
  var_93aa179bec6c9fe1 = level._effect[bundle.var_4e7de67ec753e924];

  if(var_93aa179bec6c9fe1 && self tagexists(#"j_spine4")) {
    playFXOnTag(var_93aa179bec6c9fe1, self, #"j_spine4");
  }
}

function private function_cb1d2ca2e9892437(bundle) {
  self endon(#"death");

  if(!bundle.var_29b1643e376d9072 || !bundle.var_6bac1eb1fc17f2a8) {
    return;
  }

  var_27471c220e71eb67 = lookupsoundlength(bundle.var_6bac1eb1fc17f2a8) * 0.001 ?? 0;
  assert(var_27471c220e71eb67, "<dev string:x274>");
  assert(bundle.var_cefbc6ead460f246, "<dev string:x2b5>");
  var_dcffdb0b16558c75 = bundle.var_2758d34d171d56a7 - var_27471c220e71eb67;
  var_9ac9a56aafddcce6 = bundle.var_cefbc6ead460f246;
  elapsed = 0;

  while(elapsed < var_dcffdb0b16558c75) {
    playsoundatpos(self getorigin(), bundle.var_29b1643e376d9072);
    wait var_9ac9a56aafddcce6;
    elapsed += var_9ac9a56aafddcce6;
  }

  playsoundatpos(self getorigin(), bundle.var_6bac1eb1fc17f2a8);
}

function private function_7054cbfc2446423c(params, var_3c793eed5f22ab1a) {
  var_da55798eb12048a0 = var_3c793eed5f22ab1a.var_40f8bfdccfee51bf;
  bundle = var_da55798eb12048a0.bundle;
  var_93aa179bec6c9fe1 = level._effect[bundle.var_4e7de67ec753e924];

  if(var_93aa179bec6c9fe1 && params.body && params.body tagexists(#"j_spine4")) {
    stopFXOnTag(var_93aa179bec6c9fe1, params.body, #"j_spine4");
    wait 0.5;

    if(params.body) {
      stopFXOnTag(var_93aa179bec6c9fe1, params.body, #"j_spine4");
    }
  }
}

function private function_8c5e06ee1e60aeb7(params, var_3c793eed5f22ab1a) {
  attacker = var_3c793eed5f22ab1a.attacker;
  var_da55798eb12048a0 = var_3c793eed5f22ab1a.var_40f8bfdccfee51bf;

  if(!var_da55798eb12048a0) {
    return;
  }

  bundle = var_da55798eb12048a0.bundle;

  if(attacker && var_da55798eb12048a0 && var_da55798eb12048a0.var_3cc547d7025a5c04) {
    var_da55798eb12048a0.var_3cc547d7025a5c04--;

    if(getdvarint(@ "hash_c9cc72fc1238c92c", 0)) {
      iprintlnbold("<dev string:x24c>" + var_da55798eb12048a0.var_3cc547d7025a5c04);
    }
  }

  var_d0a9d177707a4448 = self getcentroid();
  function_8ad36b9f50d770db(var_d0a9d177707a4448, attacker, bundle);
  function_dbbd5a596f1fa488(var_da55798eb12048a0);
}

function private function_e4d0bda8f3513039(bundle) {
  return {
    #weapon: bundle.var_d6003b873584d698, #damage: bundle.var_55566c226e6d7085, #radius: bundle.var_e07894aa927a454a, #sfx: bundle.var_4c7ee59c503b9f93, #vfxid: bundle.var_b56613742aa6e595
  };
}

function private function_8ad36b9f50d770db(var_d0a9d177707a4448, attacker, bundle) {
  var_aac6370277bfc864 = function_e4d0bda8f3513039(bundle);
  function_eac7c88125ad5525(var_d0a9d177707a4448, var_aac6370277bfc864);
  function_5c56e2d2591ca372(var_d0a9d177707a4448, attacker, var_aac6370277bfc864);

  if(bundle.var_be7ca49acafe51c0) {
    namespace_7bfb7f22014f83ed::function_40826e063563a661(var_d0a9d177707a4448, attacker, bundle);
  }
}

function private function_eac7c88125ad5525(var_d0a9d177707a4448, var_aac6370277bfc864) {
  effect_id = level._effect[var_aac6370277bfc864.vfxid];

  if(effect_id) {
    playFX(effect_id, var_d0a9d177707a4448);
  }

  if(var_aac6370277bfc864.sfx) {
    playsoundatpos(var_d0a9d177707a4448, var_aac6370277bfc864.sfx);
  }
}

function private function_5c56e2d2591ca372(var_d0a9d177707a4448, attacker, var_aac6370277bfc864) {
  if(getdvarint(@ "hash_c9cc72fc1238c92c", 0)) {
    sphere(var_d0a9d177707a4448, var_aac6370277bfc864.radius, (1, 0, 0), 1, 30);
  }

  nearby_ai = getaiarrayinradius(var_d0a9d177707a4448, var_aac6370277bfc864.radius);

  foreach(enemy in nearby_ai) {
    if(!isalive(enemy)) {
      continue;
    }

    if(enemy.team == attacker.team) {
      continue;
    }

    enemy dodamage(var_aac6370277bfc864.damage, var_d0a9d177707a4448, attacker, undefined, "MOD_EXPLOSIVE", var_aac6370277bfc864.weapon, "torso_upper");
  }

  function_37370dc18e5c579b(var_d0a9d177707a4448, attacker, var_aac6370277bfc864);
}

function private function_37370dc18e5c579b(var_d0a9d177707a4448, attacker, var_aac6370277bfc864) {
  self radiusdamage(var_d0a9d177707a4448, var_aac6370277bfc864.radius, var_aac6370277bfc864.damage, 1, attacker, "MOD_EXPLOSIVE", "<explicitweaponnone>", 1);
}