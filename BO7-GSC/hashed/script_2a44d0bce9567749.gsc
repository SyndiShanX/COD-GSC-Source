/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a44d0bce9567749.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_734dce84c468439b;
#using scripts\anim\utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_d00c3be3705c37ac;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"last_resort", &init);
}

function init() {
  utility::registersharedfunc(#"last_resort", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"last_resort", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"last_resort", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"last_resort", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_8a3ebf1316f9fdba && var_337abaf6a67108d0.var_d66b89c5fc670d3c) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_8a3ebf1316f9fdba);
    var_994e57629d8f02df = "last_resort_principal_vfx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[var_994e57629d8f02df] = var_79c19d93af41a9e7;
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_d66b89c5fc670d3c);
    var_c9ac32d253744ab5 = "last_resort_remote_vfx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[var_c9ac32d253744ab5] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_2681612b9f84e4b7 = var_994e57629d8f02df;
    var_337abaf6a67108d0.var_a81ffd4fc6f954b1 = var_c9ac32d253744ab5;
  }

  if(var_337abaf6a67108d0.lastresortcooldown) {
    var_337abaf6a67108d0.var_f5d74431dd8ed4da = var_337abaf6a67108d0.lastresortcooldown * 1000;
  }

  if(var_337abaf6a67108d0.var_f08486444734ee18) {
    var_337abaf6a67108d0.var_495d859af27fb969 = squared(var_337abaf6a67108d0.var_f08486444734ee18);
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(!callback::exists(#"player_damaged", &on_player_damaged));
  callback::add(#"player_damaged", &on_player_damaged);

  if(!level._effect[var_337abaf6a67108d0.var_2681612b9f84e4b7] || !level._effect[var_337abaf6a67108d0.var_a81ffd4fc6f954b1]) {
    assertmsg("<dev string:x24>");
  }

  assert(var_337abaf6a67108d0.var_f5d74431dd8ed4da, "<dev string:x47>");
  assert(var_337abaf6a67108d0.var_f81f6c9c2eedaed4, "<dev string:x71>");
  assert(var_337abaf6a67108d0.var_22dfa091ee9af79, "<dev string:xa3>");
  assert(var_337abaf6a67108d0.var_261babe11e76f6c7, "<dev string:xd8>");
  assert(var_337abaf6a67108d0.var_838dd405babcab19, "<dev string:x10e>");
  assert(var_337abaf6a67108d0.var_940e59dceaf5dca, "<dev string:x151>");
  assert(var_337abaf6a67108d0.var_495d859af27fb969, "<dev string:x193>");
  assert(var_337abaf6a67108d0.var_5fe24612f859a5bd, "<dev string:x1cf>");
  assert(var_337abaf6a67108d0.var_c285bce17969b40f, "<dev string:x208>");
  assert(var_337abaf6a67108d0.var_abad5540a4e92244, "<dev string:x248>");
  assert(var_337abaf6a67108d0.var_ef84926d8ac93c46, "<dev string:x287>");
  assert(var_337abaf6a67108d0.var_ac0f10c5ddc6b53f, "<dev string:x2c0>");
  self.var_6f4acb3147fe644e = {
    #var_1324388ce5393121: 0, #var_db2621b9f36e19b8: 0, #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_1d802e38ff2c7fa9) {
    thread function_32957c36fd2c0150(self.var_6f4acb3147fe644e, self.var_6f4acb3147fe644e.bundle);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  assert(callback::exists(#"player_damaged", &on_player_damaged));
  callback::remove(#"player_damaged", &on_player_damaged);
  self.var_6f4acb3147fe644e = undefined;
  self notify(#"hash_a58775c9caf69f67");
}

function private function_32957c36fd2c0150(var_da55798eb12048a0, bundle) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a58775c9caf69f67");

  while(true) {
    if(!var_da55798eb12048a0.var_db2621b9f36e19b8 && function_a32e28b84a768a48(var_da55798eb12048a0, bundle)) {
      var_da55798eb12048a0.var_db2621b9f36e19b8 = 1;

      if(bundle.var_db18a1a4de937b40) {
        playsoundatpos(self.origin, bundle.var_db18a1a4de937b40);
      }

      if(bundle.var_171183af47576aca && bundle.var_a23d3211566865e1) {
        self setscriptablepartstate(bundle.var_171183af47576aca, bundle.var_a23d3211566865e1, 0);
      }

      if(bundle.var_42331e5bcf393b0a) {
        pbgpostfxbundlestart(self, bundle.var_42331e5bcf393b0a);
      }

      wait bundle.var_1d802e38ff2c7fa9;

      if(bundle.var_171183af47576aca && bundle.var_81586f5d569bf9dd) {
        self setscriptablepartstate(bundle.var_171183af47576aca, bundle.var_81586f5d569bf9dd, 0);
      }

      if(bundle.var_42331e5bcf393b0a) {
        pbgpostfxbundleend(self, bundle.var_42331e5bcf393b0a);
      }
    }

    wait 0.1;
  }
}

function private function_a32e28b84a768a48(var_da55798eb12048a0, bundle) {
  return var_da55798eb12048a0.var_1324388ce5393121 && gettime() - var_da55798eb12048a0.var_1324388ce5393121 >= bundle.var_f5d74431dd8ed4da;
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_461d79e703a5521];
}

function private on_player_damaged(params) {
  var_da55798eb12048a0 = self.var_6f4acb3147fe644e;
  bundle = var_da55798eb12048a0.bundle;

  if(!var_da55798eb12048a0) {
    return;
  }

  var_2686e2c925a0a3 = bundle.var_f81f6c9c2eedaed4;
  var_1b427daee5caa57c = self.maxhealth * var_2686e2c925a0a3;

  if(self.health <= var_1b427daee5caa57c) {
    if(!var_da55798eb12048a0.var_1324388ce5393121 || gettime() - var_da55798eb12048a0.var_1324388ce5393121 >= bundle.var_f5d74431dd8ed4da) {
      if(bundle.var_461d79e703a5521) {
        thread utility::function_72b6372d2d8c997(bundle.var_461d79e703a5521, 1);
      }

      thread function_2666575ec9ccc178(var_da55798eb12048a0, bundle);
      thread function_b98e7c77a0564a2c(bundle);

      if(bundle.var_19b9f7255308e875 > 0) {
        var_217231e4e27f898a = {
          #duration: bundle.var_19b9f7255308e875, #var_9ac1e827a58377e3: bundle.var_ec234ac163ae3b70, #var_15e4e2ed38ff71d1: bundle.var_91b5c30bc3521eb3, #var_332214a1d7a1cdf5: bundle.var_e342b45db0c5e04f, #scriptable_part: bundle.var_2e0b93f742c03a54, #id: "last_resort_immunity"};
        thread utility::callsharedfunc(#"skills", #"hash_f097fe7d59e53293", var_217231e4e27f898a);
      }

      thread function_2d2e7bf4eb808ce7(bundle);
      function_1b890692cb82d22(bundle);
      var_da55798eb12048a0.var_db2621b9f36e19b8 = 0;
    }
  }
}

function private function_b98e7c77a0564a2c(bundle) {
  self endon(#"death_or_disconnect");
  ai::function_924749876ac28aae(#"last_resort", 1);

  if(bundle.var_2646095f3cbce551) {
    wait bundle.var_2646095f3cbce551;
  }

  ai::function_924749876ac28aae(#"last_resort", 0);
}

function private function_1b890692cb82d22(bundle) {
  var_7c8c50a28f825baf = self.maxhealth * bundle.var_261babe11e76f6c7;
  new_health = int(self.health + var_7c8c50a28f825baf);
  self.health = minint(new_health, self.maxhealth);
}

function private function_2666575ec9ccc178(var_da55798eb12048a0, bundle) {
  self endon(#"death_or_disconnect");
  enemies_in_range = function_d51b4d2bee3ead3b(bundle.var_ef84926d8ac93c46, bundle);
  var_da55798eb12048a0.var_1324388ce5393121 = gettime();
  function_b72d46af97dea9b3(bundle.var_2681612b9f84e4b7, bundle.var_5fe24612f859a5bd);

  if(!enemies_in_range.size) {
    return;
  }

  foreach(enemy in enemies_in_range) {
    distance = distancesquared(self.origin, enemy.origin);

    if(distance <= bundle.var_495d859af27fb969) {
      function_38564ed5f2c68089(enemy, bundle.var_838dd405babcab19, bundle.var_940e59dceaf5dca, bundle);
      continue;
    }

    enemy function_b72d46af97dea9b3(bundle.var_a81ffd4fc6f954b1, bundle.var_ac0f10c5ddc6b53f);
    function_38564ed5f2c68089(enemy, bundle.var_c285bce17969b40f, bundle.var_abad5540a4e92244, bundle);
  }
}

function private function_38564ed5f2c68089(enemy, zombie_damage, var_46166bd3ef23e211, bundle) {
  damage = 0;

  if(enemy.type == "zombie") {
    if(bundle.lastresortknockdown) {
      enemy utility::callsharedfunc(#"zombie", #"knockdownzombie", self.origin, bundle.var_f9794c752ee1a9b1);
    }

    damage = zombie_damage;
  } else if(enemy.type == "human") {
    if(bundle.lastresortknockdown) {
      enemy notify(#"flashbang", enemy.origin, 1, undefined, self, self.team, bundle.var_16ba2d09542a8b21);
    }

    damage = var_46166bd3ef23e211;
  }

  enemy dodamage(damage, enemy.origin, self, self, "MOD_EXPLOSIVE", bundle.var_461d79e703a5521, "torso_upper");
}

function private function_b72d46af97dea9b3(vfx, sfx) {
  fx = utility::getfx(vfx);
  playFXOnTag(fx, self, "tag_origin");
  playsoundatpos(self.origin, sfx);
}

function private function_d51b4d2bee3ead3b(range, bundle) {
  enemies_in_range = [];
  var_683b5ad3ab170b76 = getaiarrayinradius(self.origin, range);

  foreach(agent in var_683b5ad3ab170b76) {
    if(!function_4de5a741f5baa1c4(agent, bundle)) {
      continue;
    }

    enemies_in_range[enemies_in_range.size] = agent;
  }

  return enemies_in_range;
}

function private function_4de5a741f5baa1c4(agent, bundle) {
  if(agent.team == self.team) {
    return false;
  }

  var_d7437a31e5bc7bb3 = agent namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(!var_d7437a31e5bc7bb3 || var_d7437a31e5bc7bb3 > bundle.var_22dfa091ee9af79) {
    return false;
  }

  if(agent zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  return true;
}

function private function_2d2e7bf4eb808ce7(bundle) {
  self endon(#"death_or_disconnect");
  weapons_list = self getweaponslistprimaries();

  if(bundle.var_65f076f9ed49bc6a) {
    assert(bundle.var_c2be81da6f2f7dd1, "<dev string:x2f6>");
    var_2324841d16f52f59 = bundle.var_36e5d972819cf161;
    thread weapon::infiniteammothread(var_2324841d16f52f59, weapons_list, 0);
    wait bundle.var_c2be81da6f2f7dd1;
    thread weapon::stopinfiniteammothread();
  }
}