/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5eaabb8421af2e69.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using script_7edf952f8921aa6b;
#using scripts\anim\utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\utility\weapon;

#namespace namespace_d00c3be3705c37ac;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"last_resort", &init);
}

function init() {
  utility::registersharedfunc(#"last_resort", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"last_resort", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"last_resort", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"last_resort"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(!var_337abaf6a67108d0.var_8a3ebf1316f9fdba || !var_337abaf6a67108d0.var_d66b89c5fc670d3c) {
      continue;
    }

    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_8a3ebf1316f9fdba);
    var_994e57629d8f02df = "last_resort_principal_vfx_" + rarity;
    level._effect[var_994e57629d8f02df] = var_79c19d93af41a9e7;
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_d66b89c5fc670d3c);
    var_c9ac32d253744ab5 = "last_resort_remote_vfx_" + rarity;
    level._effect[var_c9ac32d253744ab5] = var_79c19d93af41a9e7;
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"last_resort"][rarity];
  assert(!callback::exists(#"player_damaged", &on_player_damaged));
  callback::add(#"player_damaged", &on_player_damaged);
  var_994e57629d8f02df = "last_resort_principal_vfx_" + rarity;
  var_c9ac32d253744ab5 = "last_resort_remote_vfx_" + rarity;

  if(!level._effect[var_994e57629d8f02df] || !level._effect[var_c9ac32d253744ab5]) {
    assertmsg("<dev string:x24>");
  }

  self.var_d00c3be3705c37ac = {
    #var_fac32eb3e9f6d250: var_337abaf6a67108d0.var_1d802e38ff2c7fa9, #var_73b30ee4a8f80a3a: var_337abaf6a67108d0.var_42331e5bcf393b0a, #var_d3562b8910d80fcf: var_337abaf6a67108d0.var_db18a1a4de937b40, #var_55d9196bc22d7f03: var_337abaf6a67108d0.var_81586f5d569bf9dd, #var_4dce98d05aa2547f: var_337abaf6a67108d0.var_a23d3211566865e1, #var_7ea12c50aec4fc11: var_337abaf6a67108d0.var_171183af47576aca, #var_adfb908d8065dd97: 0, #var_733173303143e7e7: var_337abaf6a67108d0.var_461d79e703a5521, #var_b7b65479fa84c9f1: var_337abaf6a67108d0.var_36e5d972819cf161, #var_3170d974efa27f4e: var_337abaf6a67108d0.var_c2be81da6f2f7dd1, #var_1278e4a51b8daf1f: var_337abaf6a67108d0.var_65f076f9ed49bc6a, #var_2331cf908c58994e: var_337abaf6a67108d0.var_ec234ac163ae3b70, #var_ab774a255c129c83: var_337abaf6a67108d0.var_91b5c30bc3521eb3, #var_85579370d56bba7f: var_337abaf6a67108d0.var_e342b45db0c5e04f, #var_fe5b0f7c32cf2ecd: var_337abaf6a67108d0.var_2e0b93f742c03a54, #var_c9f9c6bd7fd87f05: var_337abaf6a67108d0.var_19b9f7255308e875, #var_50b0968586661cc: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_ac0f10c5ddc6b53f, "No remote explosion SFX defined for Last Resort skill"), #var_daaf906839c83ccf: utility::function_b720276ae54a4d70(var_c9ac32d253744ab5, "No remote explosion VFX defined for Last Resort skill"), #var_5376dc9b4dee7123: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_ef84926d8ac93c46, "No remote explosion radius defined for Last Resort skill"), #var_131b2b6a6e2eed3e: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_abad5540a4e92244, "No remote explosion human damage defined for Last Resort skill"), #var_7e94aead34163921: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_c285bce17969b40f, "No remote explosion zombie damage defined for Last Resort skill"), #var_bb17b578bf61b344: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_5fe24612f859a5bd, "No principal explosion SFX defined for Last Resort skill"), #var_8fa23c789f8cea87: utility::function_b720276ae54a4d70(var_994e57629d8f02df, "No principal explosion VFX defined for Last Resort skill"), #var_9047123942d8fc4b: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_f08486444734ee18, "No principal explosion radius defined for Last Resort skill"), #var_ac1d7b085cfb01c6: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_940e59dceaf5dca, "No principal explosion human damage defined for Last Resort skill"), #var_d7eda4160d78b529: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_838dd405babcab19, "No principal explosion zombie damage defined for Last Resort skill"), #var_4cc78fb48f0e1eb3: var_337abaf6a67108d0.var_f9794c752ee1a9b1, #var_a04ebeb3e1297b0b: var_337abaf6a67108d0.var_16ba2d09542a8b21, #var_e848a431ade7020c: var_337abaf6a67108d0.lastresortknockdown, #var_9767f3df71ac6508: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_261babe11e76f6c7, "No health regen percent defined for Last Resort skill"), #var_39eb537d9ebb3fd9: var_337abaf6a67108d0.var_2646095f3cbce551, #cooldown_ms: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.lastresortcooldown, "No cooldown defined for Last Resort skill") * 1000, #var_e4416890f3c03726: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_22dfa091ee9af79, "No affected enemy tier defined for Last Resort skill"), #var_2686e2c925a0a3: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_f81f6c9c2eedaed4, "No health threshold defined for Last Resort skill")
  };

  if(self.var_d00c3be3705c37ac.var_fac32eb3e9f6d250) {
    thread function_32957c36fd2c0150();
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  assert(callback::exists(#"player_damaged", &on_player_damaged));
  callback::remove(#"player_damaged", &on_player_damaged);
  self.var_d00c3be3705c37ac = undefined;
  self notify(#"hash_a58775c9caf69f67");
}

function private function_32957c36fd2c0150() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a58775c9caf69f67");

  while(true) {
    if(!self.var_d00c3be3705c37ac.var_adfb908d8065dd97 && function_a32e28b84a768a48()) {
      self.var_d00c3be3705c37ac.var_adfb908d8065dd97 = 1;

      if(self.var_d00c3be3705c37ac.var_d3562b8910d80fcf) {
        playsoundatpos(self.origin, self.var_d00c3be3705c37ac.var_d3562b8910d80fcf);
      }

      if(self.var_d00c3be3705c37ac.var_7ea12c50aec4fc11 && self.var_d00c3be3705c37ac.var_4dce98d05aa2547f) {
        self setscriptablepartstate(self.var_d00c3be3705c37ac.var_7ea12c50aec4fc11, self.var_d00c3be3705c37ac.var_4dce98d05aa2547f, 0);
      }

      if(self.var_d00c3be3705c37ac.var_73b30ee4a8f80a3a) {
        pbgpostfxbundlestart(self, self.var_d00c3be3705c37ac.var_73b30ee4a8f80a3a);
      }

      wait self.var_d00c3be3705c37ac.var_fac32eb3e9f6d250;

      if(self.var_d00c3be3705c37ac.var_7ea12c50aec4fc11 && self.var_d00c3be3705c37ac.var_55d9196bc22d7f03) {
        self setscriptablepartstate(self.var_d00c3be3705c37ac.var_7ea12c50aec4fc11, self.var_d00c3be3705c37ac.var_55d9196bc22d7f03, 0);
      }

      if(self.var_d00c3be3705c37ac.var_73b30ee4a8f80a3a) {
        pbgpostfxbundleend(self, self.var_d00c3be3705c37ac.var_73b30ee4a8f80a3a);
      }
    }

    wait 0.1;
  }
}

function private function_a32e28b84a768a48() {
  return self.var_d00c3be3705c37ac.var_6de8f05e0c85d773 && gettime() - self.var_d00c3be3705c37ac.var_6de8f05e0c85d773 >= self.var_d00c3be3705c37ac.cooldown_ms;
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_461d79e703a5521];
}

function private on_player_damaged(params) {
  if(!self.var_d00c3be3705c37ac) {
    return;
  }

  var_2686e2c925a0a3 = self.var_d00c3be3705c37ac.var_2686e2c925a0a3;
  var_1b427daee5caa57c = self.maxhealth * var_2686e2c925a0a3;

  if(self.health <= var_1b427daee5caa57c) {
    if(!self.var_d00c3be3705c37ac.var_6de8f05e0c85d773 || gettime() - self.var_d00c3be3705c37ac.var_6de8f05e0c85d773 >= self.var_d00c3be3705c37ac.cooldown_ms) {
      if(self.var_d00c3be3705c37ac.var_733173303143e7e7) {
        thread utility::function_72b6372d2d8c997(self.var_d00c3be3705c37ac.var_733173303143e7e7, 1);
      }

      thread function_2666575ec9ccc178();
      thread function_b98e7c77a0564a2c();

      if(self.var_d00c3be3705c37ac.var_c9f9c6bd7fd87f05 > 0) {
        var_217231e4e27f898a = {
          #duration: self.var_d00c3be3705c37ac.var_c9f9c6bd7fd87f05, #var_9ac1e827a58377e3: self.var_d00c3be3705c37ac.var_2331cf908c58994e, #var_15e4e2ed38ff71d1: self.var_d00c3be3705c37ac.var_ab774a255c129c83, #var_332214a1d7a1cdf5: self.var_d00c3be3705c37ac.var_85579370d56bba7f, #scriptable_part: self.var_d00c3be3705c37ac.var_fe5b0f7c32cf2ecd, #id: "last_resort_immunity"};
        thread utility::callsharedfunc(#"skills", #"hash_f097fe7d59e53293", var_217231e4e27f898a);
      }

      thread function_2d2e7bf4eb808ce7();
      function_1b890692cb82d22();
      self.var_d00c3be3705c37ac.var_adfb908d8065dd97 = 0;
    }
  }
}

function private function_b98e7c77a0564a2c() {
  self endon(#"death_or_disconnect");
  ai::function_924749876ac28aae(#"last_resort", 1);

  if(self.var_d00c3be3705c37ac.var_39eb537d9ebb3fd9) {
    wait self.var_d00c3be3705c37ac.var_39eb537d9ebb3fd9;
  }

  ai::function_924749876ac28aae(#"last_resort", 0);
}

function private function_1b890692cb82d22() {
  var_7c8c50a28f825baf = self.maxhealth * self.var_d00c3be3705c37ac.var_9767f3df71ac6508;
  new_health = int(self.health + var_7c8c50a28f825baf);
  self.health = minint(new_health, self.maxhealth);
}

function private function_2666575ec9ccc178() {
  self endon(#"death_or_disconnect");
  enemies_in_range = function_d51b4d2bee3ead3b(self.var_d00c3be3705c37ac.var_5376dc9b4dee7123);
  self.var_d00c3be3705c37ac.var_6de8f05e0c85d773 = gettime();
  function_b72d46af97dea9b3(self.var_d00c3be3705c37ac.var_8fa23c789f8cea87, self.var_d00c3be3705c37ac.var_bb17b578bf61b344);

  if(!enemies_in_range.size) {
    return;
  }

  var_9047123942d8fc4b = squared(self.var_d00c3be3705c37ac.var_9047123942d8fc4b);

  foreach(enemy in enemies_in_range) {
    distance = distancesquared(self.origin, enemy.origin);

    if(distance <= var_9047123942d8fc4b) {
      function_38564ed5f2c68089(enemy, self.var_d00c3be3705c37ac.var_e848a431ade7020c, self.var_d00c3be3705c37ac.var_4cc78fb48f0e1eb3, self.var_d00c3be3705c37ac.var_a04ebeb3e1297b0b, self.var_d00c3be3705c37ac.var_d7eda4160d78b529, self.var_d00c3be3705c37ac.var_ac1d7b085cfb01c6);
      continue;
    }

    enemy function_b72d46af97dea9b3(self.var_d00c3be3705c37ac.var_daaf906839c83ccf, self.var_d00c3be3705c37ac.var_50b0968586661cc);
    function_38564ed5f2c68089(enemy, self.var_d00c3be3705c37ac.var_e848a431ade7020c, self.var_d00c3be3705c37ac.var_4cc78fb48f0e1eb3, self.var_d00c3be3705c37ac.var_a04ebeb3e1297b0b, self.var_d00c3be3705c37ac.var_7e94aead34163921, self.var_d00c3be3705c37ac.var_131b2b6a6e2eed3e);
  }
}

function private function_38564ed5f2c68089(enemy, var_3d56eaf3aeac0b4, magnitude, var_a04ebeb3e1297b0b, zombie_damage, var_46166bd3ef23e211) {
  damage = 0;

  if(enemy.type == "zombie") {
    if(var_3d56eaf3aeac0b4) {
      enemy utility::callsharedfunc(#"zombie", #"knockdownzombie", self.origin, magnitude);
    }

    damage = zombie_damage;
  } else if(enemy.type == "human") {
    if(var_3d56eaf3aeac0b4) {
      enemy notify(#"flashbang", enemy.origin, 1, undefined, self, self.team, var_a04ebeb3e1297b0b);
    }

    damage = var_46166bd3ef23e211;
  }

  enemy dodamage(damage, enemy.origin, self, self, "MOD_EXPLOSIVE", self.var_d00c3be3705c37ac.var_733173303143e7e7, "torso_upper");
}

function private function_b72d46af97dea9b3(vfx, sfx) {
  fx = utility::getfx(vfx);
  playFXOnTag(fx, self, "tag_origin");
  playsoundatpos(self.origin, sfx);
}

function private function_d51b4d2bee3ead3b(range) {
  enemies_in_range = [];
  var_683b5ad3ab170b76 = getaiarrayinradius(self.origin, range);

  foreach(agent in var_683b5ad3ab170b76) {
    if(!function_4de5a741f5baa1c4(agent)) {
      continue;
    }

    enemies_in_range[enemies_in_range.size] = agent;
  }

  return enemies_in_range;
}

function private function_4de5a741f5baa1c4(agent) {
  if(!isalive(agent)) {
    utility::callsharedfunc(#"skills", #"hash_1b1f0da753019fa9", #"last_resort");
    return false;
  }

  if(agent.team == self.team) {
    return false;
  }

  var_d7437a31e5bc7bb3 = agent namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(!var_d7437a31e5bc7bb3 || var_d7437a31e5bc7bb3 > self.var_d00c3be3705c37ac.var_e4416890f3c03726) {
    return false;
  }

  if(agent zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  return true;
}

function private function_2d2e7bf4eb808ce7() {
  self endon(#"death_or_disconnect");
  weapons_list = self getweaponslistprimaries();

  if(self.var_d00c3be3705c37ac.var_1278e4a51b8daf1f) {
    assert(self.var_d00c3be3705c37ac.var_3170d974efa27f4e, "<dev string:x47>");
    var_2324841d16f52f59 = self.var_d00c3be3705c37ac.var_b7b65479fa84c9f1;
    thread weapon::infiniteammothread(var_2324841d16f52f59, weapons_list, 0);
    wait self.var_d00c3be3705c37ac.var_3170d974efa27f4e;
    thread weapon::stopinfiniteammothread();
  }
}