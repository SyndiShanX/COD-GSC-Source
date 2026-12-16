/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_648cc8b4482728f6.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_432ad3b943d7c6c;
#using script_459d37d348a75c7f;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_455791c12a7ab58b;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"rampage", &init);
}

function init() {
  utility::registersharedfunc(#"rampage", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"rampage", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  callback::add(#"on_ai_killed", &function_27e23881e5a37b5c);
  callback::add(#"player_death", &function_27e23881e5a37b5c);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"rampage"][rarity];
  self.var_91d5a96f6863f79 = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_bd25f191f2ff78f, "Missing rampage rapid kills time window");
  self.var_83a8fe3da9312cb8 = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_80b0e1fbebcc8ddf, "Missing rampage rapid kills required");
  self.var_7493aaf084b235f9 = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_92249f919f7b7fc8, "Missing rampage rapid kills damage multiplier");
  self.var_c5945c7d7bf0c78e = utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_2765e83c97f7b58, "Missing rampage rapid kills damage multiplier duration");
  self.var_a34cac2be1b6a2c7 = var_337abaf6a67108d0.var_e131d981b4f49a2e;
  return isDefined(self.var_7493aaf084b235f9);
}

function private function_c51f1692ecb73bfe() {
  self notify(#"end_skill_rampage");
  namespace_9bde28f6fb0d35d1::function_4d56ceca482a18bb(#"rampage");
  self.var_91d5a96f6863f79 = undefined;
  self.var_83a8fe3da9312cb8 = undefined;
  self.var_7493aaf084b235f9 = undefined;
  self.var_c5945c7d7bf0c78e = undefined;
  self.var_18204fe3dba77a97 = undefined;
  self.var_a34cac2be1b6a2c7 = undefined;
  function_fb53c860b03a94ea();
}

function private function_27e23881e5a37b5c(params) {
  attacker = params.attacker ?? params.eattacker;

  if(!attacker.var_91d5a96f6863f79) {
    return;
  }

  var_642bad836ffac1c3 = function_e23da3e70ef873dc(attacker, params);

  if(var_642bad836ffac1c3) {
    attacker.var_18204fe3dba77a97 = [];
    attacker thread function_a5e06f233a8e069b();
  }
}

function private function_a5e06f233a8e069b(attacker) {
  self notify("9da105072e1c8395");
  self endon("9da105072e1c8395");
  self endon(#"end_skill_rampage");
  self endon(#"death_or_disconnect");

  if(getdvarint(@ "hash_1007d717a8e98f10", 0)) {
    self iprintlnbold("<dev string:x24>");
  }

  function_fb53c860b03a94ea();
  function_a646246d46144ab6();
  var_8ead7e011246fbd0 = self.var_c5945c7d7bf0c78e;
  namespace_9bde28f6fb0d35d1::function_faf7ed88035696ef(#"rampage", var_8ead7e011246fbd0, var_8ead7e011246fbd0, "end_skill_rampage");
  wait var_8ead7e011246fbd0;
  function_fb53c860b03a94ea();

  if(getdvarint(@ "hash_1007d717a8e98f10", 0)) {
    self iprintlnbold("<dev string:x45>");
  }
}

function private function_a646246d46144ab6() {
  self notify("642c9cf7d99043e8");
  self endon("642c9cf7d99043e8");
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
  var_786baafee0050f49 = params.idamage;

  if(params.sweapon == attacker.var_6fac49eb7421f877) {
    var_786baafee0050f49 *= attacker.var_7493aaf084b235f9;
    attacker function_d5bf26cf8c19220b(attacker.var_a34cac2be1b6a2c7);
  } else {
    attacker.var_6fac49eb7421f877 = undefined;
    attacker function_fb53c860b03a94ea();
  }

  return var_786baafee0050f49;
}

function private function_d5bf26cf8c19220b(sfx) {
  if(sfx) {
    self playsoundtoplayer(sfx, self);
  }
}

function private function_e23da3e70ef873dc(attacker, params) {
  if(!isDefined(attacker.var_18204fe3dba77a97)) {
    attacker.var_18204fe3dba77a97 = [];
  }

  current_time = gettime();
  attacker.var_18204fe3dba77a97[attacker.var_18204fe3dba77a97.size] = current_time;
  var_d30e5c3d1ae57c0d = current_time - utility::function_4b74c15943231980(attacker.var_91d5a96f6863f79);
  var_d6c77036808a7aa = [];

  foreach(timestamp in attacker.var_18204fe3dba77a97) {
    if(timestamp >= var_d30e5c3d1ae57c0d) {
      var_d6c77036808a7aa[var_d6c77036808a7aa.size] = timestamp;
    }
  }

  if(attacker.var_6fac49eb7421f877 && attacker.var_6fac49eb7421f877 != params.sweapon) {
    var_d6c77036808a7aa = [];
    var_d6c77036808a7aa[var_d6c77036808a7aa.size] = current_time;
  }

  attacker.var_6fac49eb7421f877 = params.sweapon;
  attacker.var_18204fe3dba77a97 = var_d6c77036808a7aa;

  if(getdvarint(@ "hash_1007d717a8e98f10", 0)) {
    attacker iprintlnbold("<dev string:x67>" + attacker.var_18204fe3dba77a97.size + "<dev string:x85>" + attacker.var_83a8fe3da9312cb8);
  }

  return attacker.var_18204fe3dba77a97.size >= attacker.var_83a8fe3da9312cb8;
}