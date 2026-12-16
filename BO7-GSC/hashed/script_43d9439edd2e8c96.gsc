/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43d9439edd2e8c96.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\mp\agents\agent_utils.gsc;
#using script_5bcddb9b3157c08c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_455791c12a7ab58b;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"rampage", &init);
}

function init() {
  utility::registersharedfunc(#"rampage", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"rampage", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"rampage", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  callback::add(#"on_ai_killed", &function_27e23881e5a37b5c);
  callback::add(#"player_death", &function_27e23881e5a37b5c);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_bd25f191f2ff78f) {
    var_337abaf6a67108d0.var_38e132d7f76e934f = utility::function_4b74c15943231980(var_337abaf6a67108d0.var_bd25f191f2ff78f);
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_38e132d7f76e934f, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_80b0e1fbebcc8ddf, "<dev string:x4c>");
  assert(var_337abaf6a67108d0.var_92249f919f7b7fc8, "<dev string:x71>");
  assert(var_337abaf6a67108d0.var_2765e83c97f7b58, "<dev string:x9f>");
  self.var_41325c50d6a52126 = {
    #lastweaponused: undefined, #var_38ab74b0227b60d6: undefined, #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"end_skill_rampage");
  namespace_9bde28f6fb0d35d1::function_4d56ceca482a18bb(#"rampage");
  self.var_41325c50d6a52126 = undefined;
  function_fb53c860b03a94ea();
}

function private function_27e23881e5a37b5c(params) {
  attacker = params.attacker ?? params.eattacker;
  var_da55798eb12048a0 = attacker.var_41325c50d6a52126;

  if(!var_da55798eb12048a0) {
    return;
  }

  bundle = var_da55798eb12048a0.bundle;
  var_642bad836ffac1c3 = function_e23da3e70ef873dc(attacker, params, var_da55798eb12048a0, bundle);

  if(var_642bad836ffac1c3) {
    var_da55798eb12048a0.var_38ab74b0227b60d6 = [];
    attacker thread function_a5e06f233a8e069b(bundle);
  }
}

function private function_a5e06f233a8e069b(bundle) {
  self notify(#"hash_b48557e2c0d6070d");
  self endon(#"hash_b48557e2c0d6070d");
  self endon(#"end_skill_rampage");
  self endon(#"death_or_disconnect");

  if(getdvarint(@ "hash_1007d717a8e98f10", 0)) {
    self iprintlnbold("<dev string:xd6>");
  }

  function_fb53c860b03a94ea();
  function_a646246d46144ab6();
  var_8ead7e011246fbd0 = bundle.var_2765e83c97f7b58;
  namespace_9bde28f6fb0d35d1::function_faf7ed88035696ef(#"rampage", var_8ead7e011246fbd0, var_8ead7e011246fbd0, "end_skill_rampage");
  wait var_8ead7e011246fbd0;
  function_fb53c860b03a94ea();

  if(getdvarint(@ "hash_1007d717a8e98f10", 0)) {
    self iprintlnbold("<dev string:xf7>");
  }
}

function private function_a646246d46144ab6() {
  self notify(#"hash_7e3399d0bc22b0a7");
  self endon(#"hash_7e3399d0bc22b0a7");
  agent_utils::function_bc89b9076dd93902(&function_5c1dc2f03857d6f6);
  zombie_utils::function_dfae6a5bd222c586(&function_5c1dc2f03857d6f6);
}

function private function_fb53c860b03a94ea() {
  agent_utils::function_def5273cfe3c9109(&function_5c1dc2f03857d6f6);
  zombie_utils::function_10c0c35c21e3ed9d(&function_5c1dc2f03857d6f6);
}

function private function_5c1dc2f03857d6f6(params) {
  attacker = params.eattacker ?? params.attacker;
  assert(isPlayer(attacker));
  var_da55798eb12048a0 = attacker.var_41325c50d6a52126;
  bundle = var_da55798eb12048a0.bundle;
  var_786baafee0050f49 = params.idamage;

  if(params.sweapon == var_da55798eb12048a0.lastweaponused) {
    var_786baafee0050f49 *= bundle.var_92249f919f7b7fc8;
    attacker function_d5bf26cf8c19220b(bundle.var_e131d981b4f49a2e);
  } else {
    var_da55798eb12048a0.lastweaponused = undefined;
    attacker function_fb53c860b03a94ea();
  }

  return var_786baafee0050f49;
}

function private function_d5bf26cf8c19220b(sfx) {
  if(sfx) {
    self playsoundtoplayer(sfx, self);
  }
}

function private function_e23da3e70ef873dc(attacker, params, var_da55798eb12048a0, bundle) {
  if(!isDefined(var_da55798eb12048a0.var_38ab74b0227b60d6)) {
    var_da55798eb12048a0.var_38ab74b0227b60d6 = [];
  }

  current_time = gettime();
  var_da55798eb12048a0.var_38ab74b0227b60d6[var_da55798eb12048a0.var_38ab74b0227b60d6.size] = current_time;
  var_d30e5c3d1ae57c0d = current_time - bundle.var_38e132d7f76e934f;
  var_d6c77036808a7aa = [];

  foreach(timestamp in var_da55798eb12048a0.var_38ab74b0227b60d6) {
    if(timestamp >= var_d30e5c3d1ae57c0d) {
      var_d6c77036808a7aa[var_d6c77036808a7aa.size] = timestamp;
    }
  }

  if(!utility::isbulletdamage(params.smeansofdeath)) {
    var_d6c77036808a7aa = [];
    var_da55798eb12048a0.lastweaponused = undefined;
    var_da55798eb12048a0.var_38ab74b0227b60d6 = undefined;
    return false;
  }

  if(function_baaad8889b53c41a(params, var_da55798eb12048a0)) {
    var_d6c77036808a7aa = [];
    var_d6c77036808a7aa[var_d6c77036808a7aa.size] = current_time;
  }

  var_da55798eb12048a0.lastweaponused = params.sweapon;
  var_da55798eb12048a0.var_38ab74b0227b60d6 = var_d6c77036808a7aa;

  if(getdvarint(@ "hash_1007d717a8e98f10", 0)) {
    attacker iprintlnbold("<dev string:x119>" + var_da55798eb12048a0.var_38ab74b0227b60d6.size + "<dev string:x137>" + bundle.var_80b0e1fbebcc8ddf);
  }

  return var_da55798eb12048a0.var_38ab74b0227b60d6.size >= bundle.var_80b0e1fbebcc8ddf;
}

function private function_baaad8889b53c41a(params, var_da55798eb12048a0) {
  return var_da55798eb12048a0.lastweaponused && var_da55798eb12048a0.lastweaponused != params.sweapon;
}