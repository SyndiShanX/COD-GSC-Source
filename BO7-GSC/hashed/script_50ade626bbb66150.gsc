/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_50ade626bbb66150.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\laststand;

#namespace namespace_206ae65f83f6efe5;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"proximity_revival", &init);
}

function init() {
  utility::registersharedfunc(#"proximity_revival", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"proximity_revival", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"proximity_revival", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  laststand::function_b734119dc28cca1a("last_stand_revived_proximity_revival");
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_7a364679912978c) {
    var_337abaf6a67108d0.var_96a8595ca5dc869d = var_337abaf6a67108d0.var_7a364679912978c * var_337abaf6a67108d0.var_7a364679912978c;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_7a364679912978c, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_b68035b1a3cc51f2, "<dev string:x54>");
  assert(var_337abaf6a67108d0.var_9b7c4b3c767db5a1, "<dev string:x89>");
  assert(var_337abaf6a67108d0.var_6611742192b57dfc, "<dev string:xc9>");
  assert(var_337abaf6a67108d0.var_b86f93b9d789582f, "<dev string:x102>");
  assert(var_337abaf6a67108d0.var_a8f9a780375dfb4a, "<dev string:x140>");
  assert(var_337abaf6a67108d0.var_ebcb279d719a1544, "<dev string:x17c>");
  self.var_69381c5277d862db = {
    #var_1934da222552089b: [], #bundle: var_337abaf6a67108d0
  };
  thread function_92c487c9945b6f94(self.var_69381c5277d862db, var_337abaf6a67108d0);
  assert(!callback::exists(#"player_laststand", &function_40877d7c740fb895));
  assert(!callback::exists(#"player_death", &function_1f6f087fe4e955d9));
  assert(!callback::exists(#"player_disconnect", &function_1f6f087fe4e955d9));
  callback::add(#"player_laststand", &function_40877d7c740fb895);
  callback::add(#"player_death", &function_1f6f087fe4e955d9);
  callback::add(#"player_disconnect", &function_1f6f087fe4e955d9);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  function_ca70a249ccd64bf1();
  var_da55798eb12048a0 = self.var_69381c5277d862db;

  foreach(target in var_da55798eb12048a0.var_1934da222552089b) {
    function_f21d3ac0ff27308(var_da55798eb12048a0, self, target, 1);
  }

  self notify(#"hash_7c85baa1f2056eef");
  assert(callback::exists(#"player_laststand", &function_40877d7c740fb895));
  assert(callback::exists(#"player_death", &function_1f6f087fe4e955d9));
  assert(callback::exists(#"player_disconnect", &function_1f6f087fe4e955d9));
  callback::remove(#"player_laststand", &function_40877d7c740fb895);
  callback::remove(#"player_death", &function_1f6f087fe4e955d9);
  callback::remove(#"player_disconnect", &function_1f6f087fe4e955d9);
  self.var_69381c5277d862db = undefined;
  self.var_70936fe36d13ed3d = undefined;
}

function private function_92c487c9945b6f94(var_da55798eb12048a0, bundle) {
  self notify(#"hash_50599287ea94e740");
  self endon(#"hash_50599287ea94e740");
  self endon(#"death_or_disconnect");
  self endon(#"hash_7c85baa1f2056eef");

  while(true) {
    wait 1;

    if(self.inlaststand) {
      continue;
    }

    teammates = function_9996536c45055de(bundle.var_7a364679912978c, 0);

    foreach(teammate in teammates) {
      if(!teammate.inlaststand) {
        continue;
      }

      if(teammate.beingrevived) {
        continue;
      }

      if(teammate.isselfreviving) {
        continue;
      }

      if(function_3be0b64999a54a15(var_da55798eb12048a0, bundle)) {
        continue;
      }

      childthread function_9dd1d0936bbee6b7(var_da55798eb12048a0, bundle, self, teammate, function_d1924c942b5866c2(var_da55798eb12048a0, bundle), 1);
    }
  }
}

function private function_9dd1d0936bbee6b7(var_da55798eb12048a0, bundle, reviver, downed, var_c84d3a90d59e3ae1, var_ad0244ef7fae70d7 = 0) {
  if(downed.laststandreviveent.curprogress) {
    downed notify(#"hash_e149442d67863a88");
    downed.var_97cc96f1f277e149 = downed.laststandreviveent.curprogress / level.laststandrevivetimer * 1000;
  } else if(downed.var_97cc96f1f277e149) {
    downed.var_97cc96f1f277e149 = undefined;
  }

  downed.var_70936fe36d13ed3d = reviver;

  if(downed callback::exists(#"hash_bca297ef8a461ca2", &function_881e32936a99db94, undefined, 1)) {
    downed notify(#"hash_1736a4b4f65d5c91");
    downed callback::remove(#"hash_bca297ef8a461ca2", &function_881e32936a99db94);
    assert(downed callback::exists(#"hash_8a9074faaf7b732f", &function_881e32936a99db94));
    downed callback::remove(#"hash_8a9074faaf7b732f", &function_881e32936a99db94);
  }

  downed callback::add(#"hash_bca297ef8a461ca2", &function_881e32936a99db94);
  downed callback::add(#"hash_8a9074faaf7b732f", &function_881e32936a99db94);
  thread function_4dafec1dd002802(var_da55798eb12048a0, bundle, reviver, downed, var_c84d3a90d59e3ae1, var_ad0244ef7fae70d7);
  function_c2969d678daadbf2(var_da55798eb12048a0, bundle, reviver, downed, var_c84d3a90d59e3ae1, var_ad0244ef7fae70d7);
}

function private function_c2969d678daadbf2(var_da55798eb12048a0, bundle, reviver, downed, var_c84d3a90d59e3ae1, var_ad0244ef7fae70d7) {
  downed endon(#"hash_c060d6a6e503e8a7");
  downed.beingrevived = 1;

  if(var_ad0244ef7fae70d7) {
    var_da55798eb12048a0.var_1934da222552089b[var_da55798eb12048a0.var_1934da222552089b.size] = downed;
  }

  use_time = var_c84d3a90d59e3ae1 * 1000;
  var_e48d32e344f021f0 = (downed.var_97cc96f1f277e149 ?? 0) * use_time;
  radius_sq = bundle.var_96a8595ca5dc869d;
  succeeded = 0;
  var_829bcbdddf26596a = 0;

  if(!isalive(downed) || !downed.inlaststand) {
    function_f21d3ac0ff27308(var_da55798eb12048a0, reviver, downed, var_ad0244ef7fae70d7);
    return;
  }

  if(!isalive(reviver) || reviver.inlaststand || distancesquared(downed.origin, reviver.origin) > radius_sq) {
    function_48f94bb6647f9aa4(var_da55798eb12048a0, bundle, reviver, downed, var_ad0244ef7fae70d7);
    return;
  }

  function_870af707161ac4a6(reviver, downed, bundle.var_b86f93b9d789582f, bundle.var_a8f9a780375dfb4a);
  downed function_45ff0e22f9c2a44c(reviver);

  while(true) {
    waitframe();

    if(!isalive(downed) || !downed.inlaststand || downed.isselfreviving) {
      break;
    }

    if(!isalive(reviver) || reviver.inlaststand || distancesquared(downed.origin, reviver.origin) > radius_sq) {
      var_829bcbdddf26596a = 1;
      break;
    }

    var_e48d32e344f021f0 += level.frameduration;
    progress = clamp(var_e48d32e344f021f0 / use_time, 0.01, 1);
    downed.var_97cc96f1f277e149 = progress;
    downed laststand::function_88f2cf43970c4a42(progress);

    if(level.var_894cf9c132c87505) {
      laststand::updatesquadmemberlaststandreviveprogress(downed, reviver, progress, 0);
    }

    if(downed.laststandreviveent) {
      downed.laststandreviveent.curprogress = progress * level.laststandrevivetimer * 1000;
    }

    if(var_e48d32e344f021f0 >= use_time) {
      succeeded = 1;
      break;
    }
  }

  if(succeeded) {
    function_754f54f091061699(var_da55798eb12048a0, bundle, reviver, downed, var_ad0244ef7fae70d7);
    return;
  }

  if(var_829bcbdddf26596a) {
    function_48f94bb6647f9aa4(var_da55798eb12048a0, bundle, reviver, downed, var_ad0244ef7fae70d7);
    return;
  }

  function_f21d3ac0ff27308(var_da55798eb12048a0, reviver, downed, var_ad0244ef7fae70d7);
}

function private function_4dafec1dd002802(var_da55798eb12048a0, bundle, reviver, downed, var_c84d3a90d59e3ae1, var_ad0244ef7fae70d7) {
  downed endon(#"death_or_disconnect");
  downed endon(#"hash_1736a4b4f65d5c91");
  self endon(#"death_or_disconnect");
  self endon(#"hash_7c85baa1f2056eef");

  while(true) {
    downed waittill(#"hash_c060d6a6e503e8a7");
    function_870af707161ac4a6(reviver, downed, #"off");
    downed waittill(#"hash_f083a725043aa852");

    if(!downed.inlaststand || !isalive(reviver) || reviver.inlaststand) {
      function_f21d3ac0ff27308(var_da55798eb12048a0, reviver, downed, var_ad0244ef7fae70d7);
      return;
    }

    if(downed.laststandreviveent && downed.laststandreviveent.curprogress) {
      downed.var_97cc96f1f277e149 = downed.laststandreviveent.curprogress / level.laststandrevivetimer * 1000;
    }

    thread function_c2969d678daadbf2(var_da55798eb12048a0, bundle, reviver, downed, var_c84d3a90d59e3ae1, var_ad0244ef7fae70d7);
  }
}

function private function_881e32936a99db94(params) {
  reviver = self.var_70936fe36d13ed3d;
  var_da55798eb12048a0 = self.var_69381c5277d862db ?? reviver.var_69381c5277d862db;
  var_ad0244ef7fae70d7 = !self.var_69381c5277d862db;

  if(!isalive(reviver) || reviver.inlaststand) {
    function_f21d3ac0ff27308(var_da55798eb12048a0, reviver, self, var_ad0244ef7fae70d7);
    return;
  }

  function_2df0c6eb914b14d8(var_da55798eb12048a0, reviver, self, var_ad0244ef7fae70d7);
  self notify(#"hash_f083a725043aa852");
}

function private function_754f54f091061699(var_da55798eb12048a0, bundle, reviver, downed, var_ad0244ef7fae70d7) {
  downed notify(#"hash_1736a4b4f65d5c91");
  function_870af707161ac4a6(reviver, downed, bundle.var_ebcb279d719a1544);
  downed laststand::function_75e6bc3d39e1f2bb(reviver, "last_stand_revived_proximity_revival");
  function_67bf9b18aa40e956(var_da55798eb12048a0, reviver, downed, var_ad0244ef7fae70d7, 0);
}

function private function_f21d3ac0ff27308(var_da55798eb12048a0, reviver, downed, var_ad0244ef7fae70d7) {
  downed notify(#"hash_1736a4b4f65d5c91");
  function_67bf9b18aa40e956(var_da55798eb12048a0, reviver, downed, var_ad0244ef7fae70d7, 0);
  function_870af707161ac4a6(reviver, downed, #"off");
}

function private function_48f94bb6647f9aa4(var_da55798eb12048a0, bundle, reviver, downed, var_ad0244ef7fae70d7) {
  downed notify(#"hash_1736a4b4f65d5c91");
  var_5087aac817aa00ac = downed.var_97cc96f1f277e149;
  function_67bf9b18aa40e956(var_da55798eb12048a0, reviver, downed, var_ad0244ef7fae70d7, var_5087aac817aa00ac);
  function_870af707161ac4a6(reviver, downed, #"off");

  if(var_5087aac817aa00ac) {
    downed thread function_2361506bed31a670(reviver, bundle.var_b68035b1a3cc51f2);
  }
}

function private function_2361506bed31a670(reviver, var_c84d3a90d59e3ae1) {
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_exit");
  self endon(#"hash_e149442d67863a88");
  self endon(#"hash_c060d6a6e503e8a7");
  var_1efd2958939d0c05 = level.laststandrevivedecayscale;

  while(self.var_97cc96f1f277e149) {
    waitframe();

    if(!self.inlaststand) {
      break;
    }

    var_98f7f3ee0fbaae7d = level.frameduration / var_c84d3a90d59e3ae1 * 1000 * var_1efd2958939d0c05;
    self.var_97cc96f1f277e149 -= var_98f7f3ee0fbaae7d;

    if(self.var_97cc96f1f277e149 <= 0) {
      self.var_97cc96f1f277e149 = 0;

      if(self.laststandreviveent) {
        self.laststandreviveent.curprogress = 0;
      }

      break;
    }

    if(self.laststandreviveent) {
      self.laststandreviveent.curprogress = self.var_97cc96f1f277e149 * level.laststandrevivetimer * 1000;
    }
  }

  self.var_97cc96f1f277e149 = undefined;
}

function private function_2df0c6eb914b14d8(var_da55798eb12048a0, reviver, downed, var_ad0244ef7fae70d7) {
  function_870af707161ac4a6(reviver, downed, #"off");

  if(var_ad0244ef7fae70d7) {
    var_da55798eb12048a0.var_1934da222552089b = arrayremove(var_da55798eb12048a0.var_1934da222552089b, downed);
  }
}

function private function_67bf9b18aa40e956(var_da55798eb12048a0, reviver, downed, var_ad0244ef7fae70d7, var_214809ed360de69f) {
  if(!var_214809ed360de69f) {
    downed.var_97cc96f1f277e149 = undefined;
  }

  downed.beingrevived = 0;
  downed.var_70936fe36d13ed3d = undefined;

  if(downed callback::exists(#"hash_bca297ef8a461ca2", &function_881e32936a99db94, undefined, 1)) {
    downed callback::remove(#"hash_bca297ef8a461ca2", &function_881e32936a99db94);
    assert(downed callback::exists(#"hash_8a9074faaf7b732f", &function_881e32936a99db94));
    downed callback::remove(#"hash_8a9074faaf7b732f", &function_881e32936a99db94);
  }

  downed function_adfc56c36a48843c();

  if(var_ad0244ef7fae70d7) {
    var_da55798eb12048a0.var_1934da222552089b = arrayremove(var_da55798eb12048a0.var_1934da222552089b, downed);
  }
}

function private function_45ff0e22f9c2a44c(reviver) {
  self setclientomnvar("ui_reviver_id", reviver getentitynumber());
  laststand::function_7727fd17a0e3edc(6);
  var_a024cf05a47cf6f4 = self.var_97cc96f1f277e149 ?? 0.01;
  laststand::function_88f2cf43970c4a42(var_a024cf05a47cf6f4);

  if(level.var_894cf9c132c87505) {
    laststand::updatesquadmemberlaststandreviveprogress(self, reviver, var_a024cf05a47cf6f4, 0);
  }

  laststand::setplayerbeingrevivedextrainfo(1);
}

function private function_adfc56c36a48843c() {
  laststand::setplayerbeingrevivedextrainfo(0);
  laststand::function_7727fd17a0e3edc(0);
  laststand::function_88f2cf43970c4a42(0);
  self setclientomnvar("ui_reviver_id", -1);
}

function private function_40877d7c740fb895(params) {
  thread function_84167529194c3319();
}

function private function_1f6f087fe4e955d9(params) {
  function_ca70a249ccd64bf1();
}

function private function_84167529194c3319() {
  self notify(#"hash_1bd115817cccbd4a");
  self endon(#"hash_1bd115817cccbd4a");
  self endon(#"death_or_disconnect");
  self endon(#"hash_7c85baa1f2056eef");
  var_da55798eb12048a0 = self.var_69381c5277d862db;
  bundle = var_da55798eb12048a0.bundle;

  while(self.inlaststand) {
    nearby_players = function_9996536c45055de(bundle.var_7a364679912978c, 1);

    if(nearby_players.size && !self.beingrevived && !self.isselfreviving) {
      nearest = sortbydistance(nearby_players, self.origin)[0];
      self.var_70936fe36d13ed3d = nearest;
      function_9dd1d0936bbee6b7(var_da55798eb12048a0, bundle, nearest, self, bundle.var_b68035b1a3cc51f2);
      self.var_70936fe36d13ed3d = undefined;
    }

    wait 1;
  }

  self.var_70936fe36d13ed3d = undefined;
}

function private function_9996536c45055de(radius, var_10e74ff39cbd0acb) {
  return getplayersinradius(self.origin, radius, undefined, var_10e74ff39cbd0acb, [self], self.team);
}

function private function_d1924c942b5866c2(var_da55798eb12048a0, bundle) {
  var_c84d3a90d59e3ae1 = bundle.var_b68035b1a3cc51f2;
  var_9e68b57de9b83231 = var_da55798eb12048a0.var_1934da222552089b.size - 1;

  if(var_9e68b57de9b83231 && bundle.var_a1d0e93b5e081d43 > 1) {
    var_c84d3a90d59e3ae1 *= pow(bundle.var_a1d0e93b5e081d43, var_9e68b57de9b83231);
  }

  return var_c84d3a90d59e3ae1;
}

function private function_3be0b64999a54a15(var_da55798eb12048a0, bundle) {
  return var_da55798eb12048a0.var_1934da222552089b.size >= bundle.var_9b7c4b3c767db5a1;
}

function private function_ca70a249ccd64bf1() {
  var_da55798eb12048a0 = self.var_69381c5277d862db;
  bundle = var_da55798eb12048a0.bundle;
  part = bundle.var_6611742192b57dfc;

  if(self.var_70936fe36d13ed3d) {
    self.var_70936fe36d13ed3d utility::function_7c10ea82c1e305b8(part, #"off");
  }

  foreach(target in var_da55798eb12048a0.var_1934da222552089b) {
    if(target) {
      target utility::function_7c10ea82c1e305b8(part, #"off");
    }
  }
}

function private function_870af707161ac4a6(reviver, revived, var_8793f22ebf9533c5, var_9634c12c124224d7 = var_8793f22ebf9533c5) {
  var_da55798eb12048a0 = reviver.var_69381c5277d862db ?? revived.var_69381c5277d862db;

  if(!var_da55798eb12048a0) {
    return;
  }

  part = var_da55798eb12048a0.bundle.var_6611742192b57dfc;

  if(reviver) {
    reviver utility::function_7c10ea82c1e305b8(part, var_8793f22ebf9533c5);
  }

  if(revived) {
    revived utility::function_7c10ea82c1e305b8(part, var_9634c12c124224d7);
  }
}